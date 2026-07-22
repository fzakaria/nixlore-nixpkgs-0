From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] gtk-engine-murrine: drop with all themes
Date: Wed, 22 Jul 2026 17:50:02 +0000
Message-ID: <544598.c5049529026@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598#issuecomment-5049529026
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How many of these themes would continue to work if `gtk-engine-murrine` was just removed from their inputs and/or trivially patched out? For most of these I'd hazard to say it's likely only brought in for GTK 2 compat, not that they need it.
