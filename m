From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lichess-external-engine: init at a6ef15a
Date: Sat, 07 Feb 2026 11:43:58 +0000
Message-ID: <487931.rc2777452582@nixpkgs.nixlore.dev>
In-Reply-To: <487931.patch.4a55483f7c1a@nixpkgs.nixlore.dev>
References: <487931@nixpkgs.nixlore.dev> <487931.patch.4a55483f7c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487931#discussion_r2777452582
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lichess-external-engine/package.nix b/pkgs/by-name/li/lichess-external-engine/package.nix

unused anyway
```suggestion
  meta = {
    description = "Using engines running outside of the browser for analysis on lichess";
    homepage = "https://github.com/lichess-org/external-engine";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ malix ];
    mainProgram = "lichess-external-engine";
  };
```
