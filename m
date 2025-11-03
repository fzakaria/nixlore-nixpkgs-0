From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octavePackages.video: octave video package does not install __cap_ffmpeg_wrapper__.oct
Date: Mon, 03 Nov 2025 03:19:55 +0000
Message-ID: <457177.c3478768530@nixpkgs.nixlore.dev>
In-Reply-To: <457177@nixpkgs.nixlore.dev>
References: <457177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457177#issuecomment-3478768530
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethorsoe, no, I have never used this package in Octave. When I put together the `octavePackages` package set, I just included everything on the old Octave package website. 

I'll take a look at this tomorrow (maybe). This looks like the `video` Octave package does not install the necessary `.oct` files. I don't see an ffmpeg or related error here.
