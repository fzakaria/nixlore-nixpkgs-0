From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: drop
Date: Sun, 16 Nov 2025 15:44:46 +0000
Message-ID: <462267.rc2532039923@nixpkgs.nixlore.dev>
In-Reply-To: <462267.r3470264409@nixpkgs.nixlore.dev>
References: <462267@nixpkgs.nixlore.dev> <462267.r3470264409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462267#discussion_r2532039923
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tremor-rs/kafka.patch b/pkgs/by-name/tr/tremor-rs/kafka.patch
> @@ -0,0 +1,39 @@
> [...]
> + use log::Level::Debug;
> + use rdkafka::{
> +-    config::ClientConfig,
> +-    consumer::{CommitMode, Consumer, ConsumerContext, Rebalance, StreamConsumer},
> +-    error::{KafkaError, KafkaResult},
> +-    message::{BorrowedMessage, Headers, Message},
> +-    Offset, TopicPartitionList,
> ++    Offset, TopicPartitionList, config::ClientConfig, consumer::{BaseConsumer, CommitMode, Consumer, ConsumerContext, Rebalance, StreamConsumer}, error::{KafkaError, KafkaResult}, message::{BorrowedMessage, Headers, Message}

The diff should be minimised so the patch is more easily maintainable.
