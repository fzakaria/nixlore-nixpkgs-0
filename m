From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.11 -> 0.2.19
Date: Sat, 31 Jan 2026 14:03:58 +0000
Message-ID: <479590.c3828584809@nixpkgs.nixlore.dev>
In-Reply-To: <479590@nixpkgs.nixlore.dev>
References: <479590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479590#issuecomment-3828584809
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an issue with Darwin not being able to parse something in the tauri setup hook (that is injected with ), but without a Mac device, it is somewhat hard to actually debug it properly :) It would really help if you could iterate on it locally on a Mac device.
