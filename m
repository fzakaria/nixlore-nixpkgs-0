From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verapdf: pin component versions
Date: Thu, 20 Nov 2025 09:13:55 +0000
Message-ID: <463234.c3556783574@nixpkgs.nixlore.dev>
In-Reply-To: <463234@nixpkgs.nixlore.dev>
References: <463234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463234#issuecomment-3556783574
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tackling this long-standing issue!

One quick question: are there issues with transitive dependencies that are still defined using version ranges, such as `<verapdf.model.version>[1.28.0,1.29.0)</verapdf.model.version>` in `veraPDF-library`?
