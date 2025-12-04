From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow.airflow-frontend: migrate from mkYarnPackage
Date: Thu, 04 Dec 2025 20:27:12 +0000
Message-ID: <460498.c3614197947@nixpkgs.nixlore.dev>
In-Reply-To: <460498@nixpkgs.nixlore.dev>
References: <460498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460498#issuecomment-3614197947
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we make the package unbroken to properly test this?

Someone else can, I'm just trying to remove the mkYarnPackage usage.

Edit: No, its an insecure package warning. It needs to be updated to the latest version and that's not something I'm going to do.
