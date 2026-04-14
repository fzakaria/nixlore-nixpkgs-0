From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ikwiki,ikiwiki-full,imagemagick_light}: migrate to by-name
Date: Tue, 14 Apr 2026 03:40:59 +0000
Message-ID: <509652.c4241164200@nixpkgs.nixlore.dev>
In-Reply-To: <509652@nixpkgs.nixlore.dev>
References: <509652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509652#issuecomment-4241164200
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand the imagemagick part of this; it seems like it only serves to restrict the set of arguments that users of `imagemagick_light` could override, and I see no reason to do that and potentially break a user's config.
