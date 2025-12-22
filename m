From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: unable to specify android sdk 36, always get 36.1
Date: Mon, 22 Dec 2025 01:01:49 +0000
Message-ID: <472561.c3679882769@nixpkgs.nixlore.dev>
In-Reply-To: <472561@nixpkgs.nixlore.dev>
References: <472561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472561#issuecomment-3679882769
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can fix this in Gradle by using `compileSdkVersion "android-36.1"`

#470569 for the other tracking issue, this is apparently load bearing in Gradle unlike other times Google has done this. 

(so I'll be looking at this again)
