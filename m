From: "aguirre-matteo" <aguirre-matteo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibrePlugins.epubmerge: init at 3.2.0
Date: Thu, 28 Aug 2025 09:49:51 +0000
Message-ID: <435104.c3232781293@nixpkgs.nixlore.dev>
In-Reply-To: <435104@nixpkgs.nixlore.dev>
References: <435104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435104#issuecomment-3232781293
X-GitHub-Login: aguirre-matteo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I meant that. I don't know if that's the best practice, but I think given that each package is supposed to be equal to one plugin (i.e one zip file) we could just place the output directly at $out, since there's no reason to create a directory just for a single file.
