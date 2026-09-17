From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: Refactor to add Darwin support
Date: Thu, 17 Sep 2026 19:20:10 +0000
Message-ID: <535029.c5719927497@nixpkgs.nixlore.dev>
In-Reply-To: <535029@nixpkgs.nixlore.dev>
References: <535029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535029#issuecomment-5719927497
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `substituteInPlace src/lib/net/SecureUtils.cpp \ --replace-fail "file.filesystemFileName()" "std::filesystem::path(file.fileName().toStdString())`
> 
> could be an issue w/ paths w/ non latin characters someone should check thats not an issue first.

I don't think we necessarily need that fix. I'm inclined to remove it, and address it upstream. Thoughts?
