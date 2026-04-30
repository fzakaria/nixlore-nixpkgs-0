From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Thu, 30 Apr 2026 09:54:45 +0000
Message-ID: <514056.c4351458859@nixpkgs.nixlore.dev>
In-Reply-To: <514056@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#issuecomment-4351458859
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure about the warning for gst-vaapi, since it obviously causes evaluation to fail.
My idea was to inform consumers of gst-vaapi that they should migrate to gst-plugins-bad at some point. If it was just one or two packages I'd just do it myself, but there's a few of them and one is Qt 6 so my motivation to debug this is limited (don't have access to a sufficiently fast build host atm so it would take ages).

@SuperSandro2000 If you happen to have any suggestions or ideas on what the best way to handle gst-vaapi would be I'd be very curious. I am currently considering simply removing the warning and hoping that the maintainers of affected packages somehow find out about the deprecation themselves.
