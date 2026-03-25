From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: remove references to nodejs source
Date: Wed, 25 Mar 2026 03:41:25 +0000
Message-ID: <503029.c4122925277@nixpkgs.nixlore.dev>
In-Reply-To: <503029@nixpkgs.nixlore.dev>
References: <503029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503029#issuecomment-4122925277
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, I forgot that `buildNpmPackage` does magic internally so you don't have control over that. the build failure would be because it then doesn't have npm. Never mind then.
