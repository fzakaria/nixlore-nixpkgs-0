From: "weirdrock" <weirdrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej: 5.2.0 -> 5.5.0, change source url
Date: Wed, 10 Sep 2025 16:54:49 +0000
Message-ID: <439499.c3275751004@nixpkgs.nixlore.dev>
In-Reply-To: <439499@nixpkgs.nixlore.dev>
References: <439499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439499#issuecomment-3275751004
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#396968 describes the error. 
Some interactions, such as creating a project, *require* opening a file picker, which crashes the program if the gschema isn't present.
