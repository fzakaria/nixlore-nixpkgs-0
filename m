From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: broken after staging-next 2025-11-02 merge
Date: Sat, 15 Nov 2025 20:52:17 +0000
Message-ID: <461890.c3536878348@nixpkgs.nixlore.dev>
In-Reply-To: <461890@nixpkgs.nixlore.dev>
References: <461890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461890#issuecomment-3536878348
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were Darwin changes in staging-next. Did I botch removing the non-default SDK in https://github.com/NixOS/nixpkgs/commit/9d540d1b8c7764f09d57c76113d562f23d8f6845?

Edit: Yeah, I think I removed too much. `finalAttrs.buildInputs` needs to be appended to the list.
