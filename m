From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Wed, 02 Sep 2026 12:13:33 +0000
Message-ID: <495731.c5509339956@nixpkgs.nixlore.dev>
In-Reply-To: <495731@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#issuecomment-5509339956
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test was failing due to qbit-manage exiting before the check for open port completed. I fixed this by adding the schedule command which causes qbit-manage to keep running.
