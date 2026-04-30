From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmserve: init at 0.0.8
Date: Thu, 30 Apr 2026 11:08:57 +0000
Message-ID: <515018.c4351933891@nixpkgs.nixlore.dev>
In-Reply-To: <515018@nixpkgs.nixlore.dev>
References: <515018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515018#issuecomment-4351933891
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like setting 

  # Tests create a local http server to check the download functionality
  __darwinAllowLocalNetworking = true;


Might help
