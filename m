From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: dependencies issue
Date: Sun, 14 Sep 2025 21:16:26 +0000
Message-ID: <442115.c3289910174@nixpkgs.nixlore.dev>
In-Reply-To: <442115@nixpkgs.nixlore.dev>
References: <442115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442115#issuecomment-3289910174
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @eclairevoyant 

> the downloaded file is somehow invalid

This edit saved me. yt-dlp was operating with files left over by previous downloads (made by the previous release than the latest I think, as stable always lags behind a few days). I don't know why it would make a difference since all permissions were set correctly, but after deleting old temp files and downloading everything from scratch the issue disappeared.

Thanks again

EDIT: nope, apparently the issue is not solved as temp files are left over and the video is marked as downloaded, while only the temp files are downloaded instead
