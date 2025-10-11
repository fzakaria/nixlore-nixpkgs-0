From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: systemdgenie
Date: Sat, 11 Oct 2025 17:18:45 +0000
Message-ID: <449509.c3393521446@nixpkgs.nixlore.dev>
In-Reply-To: <449509@nixpkgs.nixlore.dev>
References: <449509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449509#issuecomment-3393521446
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a lot of new commits upstream https://invent.kde.org/system/systemdgenie

We can either: 
- Add lots of patches (`CMakeLists.txt` got updated a bunch) with `fetchPatch`
- Update the package to the latest `rev` (breaks with `Could not find a configuration file for package "ECM" that is compatible with requested version "6.9.0"`)
- Use `substituteInPlace`

I'd be in favor of the last option, simpler and working
