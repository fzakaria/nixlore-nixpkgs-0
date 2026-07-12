From: "yunusey" <yunusey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Sun, 12 Jul 2026 18:29:30 +0000
Message-ID: <530138.rc3566869886@nixpkgs.nixlore.dev>
In-Reply-To: <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3566869886
X-GitHub-Login: yunusey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix

Bundle dependencies for `../incubating/account/js`:

```suggestion
    chmod -R u+w ../client/js ../incubating/account/js
    cp -R ${finalAttrs.node_modules}/node_modules .
    cp -R ${finalAttrs.node_modules}/node_modules ../client/js/
    cp -R ${finalAttrs.node_modules}/node_modules ../incubating/account/js/
```
