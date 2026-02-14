From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: misleading error messages for 4xx and 5xx responses since curl 8.17.0
Date: Sat, 14 Feb 2026 18:43:21 +0000
Message-ID: <473439.c3902341138@nixpkgs.nixlore.dev>
In-Reply-To: <473439@nixpkgs.nixlore.dev>
References: <473439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473439#issuecomment-3902341138
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this was fixed in curl 8.18.0. (I _think_ in https://github.com/curl/curl/commit/dd36dacd3e1518c1744e233d4aa3ec5a3a1c7bbc but I haven't checked.)
