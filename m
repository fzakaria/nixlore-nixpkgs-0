From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.8.3-10521
Date: Tue, 13 Jan 2026 18:37:05 +0000
Message-ID: <479735.c3745805372@nixpkgs.nixlore.dev>
In-Reply-To: <479735@nixpkgs.nixlore.dev>
References: <479735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479735#issuecomment-3745805372
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also the binary `ltfs_ordered_copy` doesn't work

Was missing `python3Packages.xattr`. Added.
