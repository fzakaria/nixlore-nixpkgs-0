From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: 8.0.2 -> 8.1.5; bump nodejs version from 20 to 24
Date: Thu, 07 May 2026 08:38:36 +0000
Message-ID: <515594.r4242397513@nixpkgs.nixlore.dev>
In-Reply-To: <515594@nixpkgs.nixlore.dev>
References: <515594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515594#pullrequestreview-4242397513
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this release briefly against the [NGIpkgs demo](https://ngi.nixos.org/project/PeerTube) and it seems to be fine to me. Version [8.1.0](https://github.com/Chocobozzz/PeerTube/releases/tag/v8.1.0) switched to `sharp` for image processing which works. It also merges the `previews` directory into `thumbnails`, but since the former will still be around for comparability reasons, I guess we don't really have to worry about this for now in the module.

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
