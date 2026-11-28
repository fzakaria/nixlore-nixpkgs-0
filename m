From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_fcast-receiver_2.2.1_=E2=86=92_3.0.4?=
Date: Sat, 28 Nov 2026 14:27:44 +0000
Message-ID: <594446.c7240687706@nixpkgs.nixlore.dev>
In-Reply-To: <594446@nixpkgs.nixlore.dev>
References: <594446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594446#issuecomment-7240687706
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, 
This is indeed not the correct way to go about this. Reminder to steer clear of pasting LLM output, as per our [contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#use-of-llm-output-in-prose). 

From a quick look, it looks like we build from `tag = "electron-v${version}"`, of which the latest version is `2.2.4`. I've linked a PR to update to this version, but don't know if it contains the functionality that you're looking for.
