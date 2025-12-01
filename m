From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: Some completions are broken since 4.2.0
Date: Mon, 01 Dec 2025 01:10:49 +0000
Message-ID: <462025.c3594123964@nixpkgs.nixlore.dev>
In-Reply-To: <462025@nixpkgs.nixlore.dev>
References: <462025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462025#issuecomment-3594123964
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon It seems like this would also be an issue with the NixOS module, as you mention in your h-m PR, given the `generateCompletions` option maps over `environment.systemPackages` and is enabled by default?
