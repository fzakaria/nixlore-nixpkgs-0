From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davmail: Build from source with `ant`
Date: Sat, 18 Oct 2025 00:09:00 +0000
Message-ID: <452371.c3417547102@nixpkgs.nixlore.dev>
In-Reply-To: <452371@nixpkgs.nixlore.dev>
References: <452371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452371#issuecomment-3417547102
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should now be fixed - I used `ant jar prepare-dist` to only build the classfiles, the `lib` directory, and `davmail` script.. there's also `davmail.jar`, but can be ignored.
