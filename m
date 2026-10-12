From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkding: add darwin support
Date: Mon, 12 Oct 2026 17:16:25 +0000
Message-ID: <567455.c6129075253@nixpkgs.nixlore.dev>
In-Reply-To: <567455@nixpkgs.nixlore.dev>
References: <567455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567455#issuecomment-6129075253
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review and the great tip, @wegank! I didn't know about extensions.sharedLibrary, that is much nicer. I also changed gcc to $CC because I noticed it was pulling all of gcc into the darwin build.
