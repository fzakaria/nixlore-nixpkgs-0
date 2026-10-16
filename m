From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rea: init at 6.5.0
Date: Fri, 16 Oct 2026 01:00:04 +0000
Message-ID: <574658.c6205597549@nixpkgs.nixlore.dev>
In-Reply-To: <574658@nixpkgs.nixlore.dev>
References: <574658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574658#issuecomment-6205597549
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `Lint / nixpkgs-vet` failure looks like runner infrastructure flake rather than something in the diff: the job failed while building the vet tool itself (`Cannot build nixpkgs-vet.drv`, builder exit code 1), with `Failed to open the device 'kvm': Invalid argument` and transient cache.nixos.org download errors (HTTP2 framing / connection reset) in the log. All other checks are green. Could someone with permissions re-run it?
