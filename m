From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.PerlStrip: init at 1.2
Date: Tue, 30 Sep 2025 22:03:05 +0000
Message-ID: <447582.c3353938699@nixpkgs.nixlore.dev>
In-Reply-To: <447582@nixpkgs.nixlore.dev>
References: <447582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447582#issuecomment-3353938699
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that looks a lot closer. We'd prefer just perlPackages.<foo> and you should drop the 'version' bit after init at (`perlPackages.PerlStrip: init at 1.2`). Other than that your actual package seems to work fine.
