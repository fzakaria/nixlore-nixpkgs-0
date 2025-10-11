From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tt-topology: init at 1.2.13
Date: Sat, 11 Oct 2025 16:39:18 +0000
Message-ID: <444742.rc2423032890@nixpkgs.nixlore.dev>
In-Reply-To: <444742@nixpkgs.nixlore.dev>
References: <444742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444742#discussion_r2423032890
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-topology/default.nix b/pkgs/development/python-modules/tt-topology/default.nix

```suggestion
  pythonRemoveDeps = [
    # Remove the development dependencies that are not required at runtime
```
