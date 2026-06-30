From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace: version 26.04.0.73 is not on Citrix's website anymore, only 26.04.0.105
Date: Tue, 30 Jun 2026 19:05:43 +0000
Message-ID: <537147.c4847044888@nixpkgs.nixlore.dev>
In-Reply-To: <537147@nixpkgs.nixlore.dev>
References: <537147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537147#issuecomment-4847044888
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/534861 bumped the package to match the new download link. Unfortunately, you'll need to update your package to use the new version through an override or overlay if you didn't have the old version before they updated the link for the release preview.
