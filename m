From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: eval and build
Date: Thu, 09 Oct 2025 16:20:29 +0000
Message-ID: <437199.c3386569966@nixpkgs.nixlore.dev>
In-Reply-To: <437199@nixpkgs.nixlore.dev>
References: <437199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437199#issuecomment-3386569966
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those permanents jobs would get rebuilt from scratch every week or two.  So it's much much cheaper to do the separate jobset from time to time if the people around R desire that, especially if we do it on a single linux platform only.
