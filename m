From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Sun, 05 Oct 2025 21:39:53 +0000
Message-ID: <437992.c3369348979@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3369348979
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my build logs, it seems that enabling the insecure package override resulted in my pc building qtwebengine itself rather than downloading a binary cache. My guess is that since the package is insecure, hydra wouldnt build it, hence no cache is available. 

Try building it again, maybe close all other apps and free up system resources. Just do so with the understanding that the package *is* insecure and there may be vulnerabilities that could be exploited on your system
