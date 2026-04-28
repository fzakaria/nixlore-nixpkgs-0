From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Tue, 28 Apr 2026 13:16:33 +0000
Message-ID: <514056.c4335580125@nixpkgs.nixlore.dev>
In-Reply-To: <514056@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#issuecomment-4335580125
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents since I was just about to create a PR for this as well (to fix my issue https://github.com/NixOS/nixpkgs/issues/492107):

* gstreamer-vaapi was removed, but should be able to be built against newer GStreamer versions, according to the release notes you linked
* IMHO `separateDebugInfo = true` should be added to these libraries/plugins, some of them have it, and some don't. (see my issue https://github.com/NixOS/nixpkgs/issues/512439) Doing this in the update PR will only rebuild the world once AFAIU

Both of these issues I created are effectively dead, but I saw that @tmarkus was added as a new maintainer
