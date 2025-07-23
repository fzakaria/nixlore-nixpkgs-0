From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.systemsettings: built-in avatars are shown twice
Date: Wed, 23 Jul 2025 09:03:21 +0000
Message-ID: <426993.c3106627132@nixpkgs.nixlore.dev>
In-Reply-To: <426993@nixpkgs.nixlore.dev>
References: <426993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426993#issuecomment-3106627132
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that there's no duplicate checking done in https://github.com/KDE/plasma-workspace/blob/fabc66a8c4ab79bcf50668a192dff81671daf861/kcms/users/src/kcm.cpp#L61. I'll ask upstream.
