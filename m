From: "Kharacternyk" <Kharacternyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Sat, 07 Mar 2026 20:40:36 +0000
Message-ID: <493089.c4017303436@nixpkgs.nixlore.dev>
In-Reply-To: <493089@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#issuecomment-4017303436
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mana-byte I've replaced `dontCheckRuntimeDeps = true;` with `pythonRemoveDeps = [ "types-certifi" ];` even though you haven't pointed out `dontCheckRuntimeDeps` as a problem, please let me know if I shouldn't have done so
