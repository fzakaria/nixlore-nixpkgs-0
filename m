From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsdiff: init at 1.85
Date: Tue, 22 Jul 2025 15:28:52 +0000
Message-ID: <427461.c3103388890@nixpkgs.nixlore.dev>
In-Reply-To: <427461@nixpkgs.nixlore.dev>
References: <427461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427461#issuecomment-3103388890
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found it really hard where to place this package

The current consensus is to use `pkgs/by-name`, unless it's a library of some sort. Does Nsdiff have any value as a library? Glancing at the source, it seems to only have three scripts
