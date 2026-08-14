From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] culmus-fancy: init at 0.0.20240129.1
Date: Fri, 14 Aug 2026 18:58:47 +0000
Message-ID: <552619.r4940191136@nixpkgs.nixlore.dev>
In-Reply-To: <552619@nixpkgs.nixlore.dev>
References: <552619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552619#pullrequestreview-4940191136
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs!

I think that relying on Debian is perfectly fine in this case. If you wanted to avoid that, another option could be to fetch the original files through stable archive.org links, which is pretty common for other packages without versioned sources. Alternatively for faster updates you could try to use one of the other rolling packages the project lists, e.g. Arch's, although I'm not sure there are any with the fancy fonts.

Please squash your last two commits together into just a single one with the new package. (Keep the one adding you as maintainer separate.)
