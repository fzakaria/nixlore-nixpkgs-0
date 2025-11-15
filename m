From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbang: default dependency jdk to jdk25
Date: Sat, 15 Nov 2025 22:34:02 +0000
Message-ID: <462041.c3536995309@nixpkgs.nixlore.dev>
In-Reply-To: <462041@nixpkgs.nixlore.dev>
References: <462041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462041#issuecomment-3536995309
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to override the `jdk` setting with the current PR and it didn't work. Marking as draft for now.

Update: I fixed by using `jbangJdk` for the override.
