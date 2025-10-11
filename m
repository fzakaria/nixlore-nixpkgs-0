From: "illode" <illode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: Thumbnail generation fails 100% of the time on raw photos with error "samples_per_pixel not a whole number of bytes"
Date: Sat, 11 Oct 2025 23:58:59 +0000
Message-ID: <450972.c3393747595@nixpkgs.nixlore.dev>
In-Reply-To: <450972@nixpkgs.nixlore.dev>
References: <450972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450972#issuecomment-3393747595
X-GitHub-Login: illode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I can also confirm that reverting the libvips change fixes it. You can use the image I uploaded under CC0 as well if you'd like, although the other one is probably better as it's 10MB smaller.

Thanks for the fix, looking at the webui with a bunch of [Error Loading Image] thumbnails was driving me crazy.
