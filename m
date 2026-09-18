From: "sithlord48" <sithlord48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: Refactor to add Darwin support
Date: Fri, 18 Sep 2026 12:20:02 +0000
Message-ID: <535029.c5729887464@nixpkgs.nixlore.dev>
In-Reply-To: <535029@nixpkgs.nixlore.dev>
References: <535029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535029#issuecomment-5729887464
X-GitHub-Login: sithlord48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we necessarily need that fix. I'm inclined to remove it, and address it upstream. Thoughts?

There is nothing to address upstream. 

`Qt filesystem API — nixpkgs Qt6 disables the cxx17_filesystem feature, so QFile::filesystemFileName() is unavailable:`

We will continue to use the code we have upstream
