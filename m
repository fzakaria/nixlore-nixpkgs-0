From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qview: migrate to `Qt6` and add `HEIF` support
Date: Mon, 20 Oct 2025 12:41:57 +0000
Message-ID: <453428.c3421902459@nixpkgs.nixlore.dev>
In-Reply-To: <453428@nixpkgs.nixlore.dev>
References: <453428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453428#issuecomment-3421902459
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to touch upon is that this plugin was intended to be folded into `qtimageformats`, but seems to be in limbo due to lack of dev time with an open issue for Qt6 support as an example. This [comment](https://bugreports.qt.io/browse/QTBUG-69212?focusedId=548796&page=com.atlassian.jira.plugin.system.issuetabpanels:comment-tabpanel#comment-548796) suggests that `heic` is supported on macOS, presumably through system support. 

So, while undoubtedly useful with qt5 on systems without native `heic` support, there's a concern here that this plugin may effectively be unmaintained code. Given that, I'd like to hear from someone who's had more contact with the Qt plugin ecosystem, perhaps @K900 could chime in or suggest another reviewer for whether or not we want to include the plugin in nixpkgs?
