From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Errors with 'Failed to create VAAPI encoder'
Date: Sat, 06 Jun 2026 09:28:23 +0000
Message-ID: <469740.c4638112053@nixpkgs.nixlore.dev>
In-Reply-To: <469740@nixpkgs.nixlore.dev>
References: <469740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469740#issuecomment-4638112053
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somebody better test out https://github.com/NixOS/nixpkgs/pull/508407 and https://github.com/NixOS/nixpkgs/pull/508409 . I've made both PRs, confirmed them to be working myself, but I _really_ need some help form people having these issues to test them and confirm that it solves their issue. The VAAPI encoder is fixed, but the ffmpeg_6 just makes it correct. The other PR actually fixes AMD GPUs not working with ALVR. Please try it out.
