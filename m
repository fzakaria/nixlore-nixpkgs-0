From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: will be broken soon
Date: Fri, 24 Oct 2025 18:33:08 +0000
Message-ID: <455290.c3444403631@nixpkgs.nixlore.dev>
In-Reply-To: <455290@nixpkgs.nixlore.dev>
References: <455290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455290#issuecomment-3444403631
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yt-dlp` already broke unfortunately. Also, Deno will not be a required dependency (just like ffmpeg is not). They just highly recommend Deno from a security standpoint, since you are technically executing arbitrary code locally, outside of a sandboxed browser environment. I don't know what it'll look like though, as nothing seems to be actually implemented yet, but according to the announcement Node will work just as well. Maybe we could wrap it some way using bubblewrap, but that seems beyond the scope of the nix package itself, let me know what you think tho
