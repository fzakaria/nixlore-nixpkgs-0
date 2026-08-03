From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: fix build on darwin
Date: Mon, 03 Aug 2026 05:50:01 +0000
Message-ID: <548583.c5162784103@nixpkgs.nixlore.dev>
In-Reply-To: <548583@nixpkgs.nixlore.dev>
References: <548583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548583#issuecomment-5162784103
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opencv4 was changed to build with full ffmpeg only when used with MLT dependent packages(see #524863)  removing the override may break some packages where opencv4 needs mlt's provided ffmpeg libs in the build closure. What was failing in MLT with that in place?
