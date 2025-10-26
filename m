From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Sun, 26 Oct 2025 12:23:19 +0000
Message-ID: <455755.c3448472272@nixpkgs.nixlore.dev>
In-Reply-To: <455755@nixpkgs.nixlore.dev>
References: <455755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455755#issuecomment-3448472272
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just saw that #401730 also adds the same package. I hadn't seen this before making this PR, sorry!
The differences between this PR and that one are:
1. I have not included rosversion (I think it is for ROS 1).
2. I didn't include the setup-hook for ``ROS_OS_VERSION`` (will add that).
