From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 3.2.1 -> 3.2.2
Date: Fri, 21 Nov 2025 20:17:34 +0000
Message-ID: <446931.c3564463098@nixpkgs.nixlore.dev>
In-Reply-To: <446931@nixpkgs.nixlore.dev>
References: <446931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446931#issuecomment-3564463098
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this fixes an out-of-bounds read, hence marking as security https://github.com/malaterre/GDCM/commit/5829c95c8ac3afa9a3a3413675e948959c28a789
