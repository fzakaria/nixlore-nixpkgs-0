From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whosthere: init at 0.2.1
Date: Sat, 24 Jan 2026 11:32:23 +0000
Message-ID: <483331.c3794508059@nixpkgs.nixlore.dev>
In-Reply-To: <483331@nixpkgs.nixlore.dev>
References: <483331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483331#issuecomment-3794508059
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding
```nix
  passthru.updateScript = nix-update-script { };
  passthru.tests.version = testers.testVersion { package = whosthere; };
```
might also make sense.
