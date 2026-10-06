From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: RFC: change `Machine.systemctl` to use `Machine.succeed`
Date: Tue, 06 Oct 2026 15:18:25 +0000
Message-ID: <440661.c6019422605@nixpkgs.nixlore.dev>
In-Reply-To: <440661@nixpkgs.nixlore.dev>
References: <440661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440661#issuecomment-6019422605
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we add a allow_failure flag, downstream users who use this right now would have to change their code to use it - same amount of work as wrappign their calls into a try block

@tfc this is less about upgradability, but more about me wondering if there's __legit reasons__ to have this command failing. I guess that's why I think that this use-case should be reflected in our API.

Another alternative might be an `expect_failure` argument such that we have counterparts for `machine.succeed` & `machine.fail`.
