From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 6981 -> 7268
Date: Tue, 09 Dec 2025 02:00:05 +0000
Message-ID: <463817.c3629855703@nixpkgs.nixlore.dev>
In-Reply-To: <463817@nixpkgs.nixlore.dev>
References: <463817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463817#issuecomment-3629855703
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron we discussed this matter on Matrix in MacOS room and Emily identified an issue with Darwin linker as well as with the upstream library versioning. Please hold off from merging it, a fix is incoming some time this week. (In the future, please tag darwin-maintainers asking for help if you need help with a package.)
