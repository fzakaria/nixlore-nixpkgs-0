From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.0
Date: Wed, 22 Apr 2026 16:57:04 +0000
Message-ID: <512341.c4298231982@nixpkgs.nixlore.dev>
In-Reply-To: <512341@nixpkgs.nixlore.dev>
References: <512341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512341#issuecomment-4298231982
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS test is failing on 

```
main # [  110.762069] systemd[1]: stalwart.service: Main process exited, code=exited, status=1/FAILURE
main # [  110.763526] systemd[1]: stalwart.service: Failed with result 'exit-code'.
main # [  115.782631] systemd[1]: stalwart.service: Scheduled restart job, restart counter is at 21.
main # [  115.786679] systemd[1]: Starting Stalwart Server...
main # [  115.820550] systemd[1]: Started Stalwart Server.
main # [  115.858323] stalwart[1904]: ⚠️ Startup failed: Failed to parse data store settings at /nix/store/vq8g1xyiiwlspz9x5n81fj8qrak5v9sj-stalwart.toml: expected value at line 1 column 2
```
