From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome complains that its SUID sandbox isn't configured correctly
Date: Tue, 16 Jun 2020 05:56:27 +0000
Message-ID: <89599.c644547626@nixpkgs.nixlore.dev>
In-Reply-To: <89599@nixpkgs.nixlore.dev>
References: <89599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-644547626
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I note that, when Chromium is using the SUID sandbox, &lt;chrome://sandbox&gt; reports all the sandbox features as working—

> PID namespaces | Yes
> Network namespaces | Yes
> Seccomp-BPF sandbox | Yes
> Seccomp-BPF sandbox supports TSYNC | Yes
> Ptrace Protection with Yama LSM (Broker) | Yes
> Ptrace Protection with Yama LSM (Non-broker) | Yes

—but, when I had it using the unprivileged-user-namespace sandbox, it reported the last feature as nonfunctional:

> Ptrace Protection with Yama LSM (Non-broker) | No

The page still concluded "You are adequately sandboxed", though.
