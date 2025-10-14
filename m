From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.sh (march)
Date: Tue, 14 Oct 2025 19:05:20 +0000
Message-ID: <451983.c3403213697@nixpkgs.nixlore.dev>
In-Reply-To: <451983@nixpkgs.nixlore.dev>
References: <451983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451983#issuecomment-3403213697
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are not building python3.12, but rather the sh library.

I'm inclined to send you upstream with these issue.
