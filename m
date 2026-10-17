From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Sat, 17 Oct 2026 09:30:50 +0000
Message-ID: <572065.c6232312677@nixpkgs.nixlore.dev>
In-Reply-To: <572065@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#issuecomment-6232312677
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through all the feedback, and I think this is once again ready for a review.

It has been a very interesting process to work through the documentation! Having spent a few weeks thinking about this (and participating in the Documentation Team meetings), I have a better understanding of the dimension of this whole project.

As of now, I see two goals in sight: launching `docs.nixos.org`, and generally improving the state of the documents. In the meantime, there is an intention to move towards a different framework for producing documentation, under the influence of Diátaxis.

It's hard to efficiently tackle all of this at once, and my suggestion is to simplify meta-documentation (documentation _about_ documentation) as soon as possible: by reducing confusion on how to contribute, maybe we'll have more hands on deck soon, working more autonomously towards the greater goals.

On the matrix channel, I summarized a possible general direction:

* (reference) documentation as close to code as possible;
* guide documentation (tutorials/how-to) goes into `docs.nixos.org`;
* explanations (which is by nature more loose documentation) could find its place in `wiki.nixos.org`.

For the short term, I propose narrowing down `doc/README.md` (in particular, I'm interested in the `## Documentation conventions` subheading), and further simplifying `doc/styleguide.md`.
