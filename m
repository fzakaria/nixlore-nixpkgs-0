From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.steampy: init at 1.2.1
Date: Wed, 04 Mar 2026 21:42:21 +0000
Message-ID: <490823.rc2886284696@nixpkgs.nixlore.dev>
In-Reply-To: <490823.r3892206267@nixpkgs.nixlore.dev>
References: <490823@nixpkgs.nixlore.dev> <490823.r3892206267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490823#discussion_r2886284696
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steampy/package.nix b/pkgs/by-name/st/steampy/package.nix

### 
```suggestion
  disabledTestPaths = [
    # Require Steam credentials
    "test/test_client.py"
    "test/test_guard.py"
    "test/test_market.py"
```
