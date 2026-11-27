From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: 6.13.2 -> 7.0.1
Date: Fri, 27 Nov 2026 15:12:42 +0000
Message-ID: <579758.r6090086865@nixpkgs.nixlore.dev>
In-Reply-To: <579758@nixpkgs.nixlore.dev>
References: <579758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579758#pullrequestreview-6090086865
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Now that CEF comes from nixpkgs's `cef-binary`, most of the runpath and `buildInputs` added for the bundled CEF look unnecessary. Details inline.
