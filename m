From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphe-desktop: init at 2.5.0
Date: Sun, 15 Nov 2026 07:57:07 +0000
Message-ID: <587727.c6891363739@nixpkgs.nixlore.dev>
In-Reply-To: <587727@nixpkgs.nixlore.dev>
References: <587727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587727#issuecomment-6891363739
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @savyajha. I've added an update script which autogenerates required jar files URL and hash for bootstrapping and created two separate wrapper; `morphe-desktop` and `morphe-cli`. `morphe-desktop` always runs the GUI and `morphe-cli`always runs on the terminal
