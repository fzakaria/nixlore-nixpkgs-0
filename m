From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reimplement systemd environment
Date: Fri, 31 Oct 2025 09:33:22 +0000
Message-ID: <447729.c3472124150@nixpkgs.nixlore.dev>
In-Reply-To: <447729@nixpkgs.nixlore.dev>
References: <447729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447729#issuecomment-3472124150
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably want these things to be the same between stage 2 and stage 1

There is some subtleties required with `$PATH`, where initrd systemd needs `/bin` on path for rescue shell to work correctly iirc? I am not fully familiar with this one, but i remember enough to know we can't be completely naive here.
