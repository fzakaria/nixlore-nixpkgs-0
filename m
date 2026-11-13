From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Fri, 13 Nov 2026 18:44:58 +0000
Message-ID: <519608.c6861892794@nixpkgs.nixlore.dev>
In-Reply-To: <519608@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#issuecomment-6861892794
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also updated vpkmerge and fixed the commit names.

question for @gegnep: does vpkmerge-cli need to be kept at the version that's used by the upstream grimoire flake? i held back on updating it to 0.30.1 because girmoire's flake depended upon the previous version. if I had build this grimoire package with the more up-to-date vpkmerge, would it be okay?
