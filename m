From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: creates multiple `.desktop` units
Date: Thu, 13 Nov 2025 22:12:15 +0000
Message-ID: <461381.c3529927479@nixpkgs.nixlore.dev>
In-Reply-To: <461381@nixpkgs.nixlore.dev>
References: <461381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461381#issuecomment-3529927479
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same as #421790

Underlying issue seems to be your launcher not honoring `NoDisplay` - https://gitlab.gnome.org/GNOME/gtk/-/issues/1581#note_1084509 - so you should likely file a bug there.
