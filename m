From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Fri, 14 Nov 2025 17:54:11 +0000
Message-ID: <451977.c3533909017@nixpkgs.nixlore.dev>
In-Reply-To: <451977@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#issuecomment-3533909017
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda, would you mind taking another look? I've updated it to use the [native systemd credentials support](https://docs.immichkiosk.app/configuration/core/#systemd-credential), which removed the need for a wrapper script. Built and deployed to my aarch64-linux box and it's running fine:

```
17:44:34 INFO Loaded Immich API key source="systemd credential"
```
